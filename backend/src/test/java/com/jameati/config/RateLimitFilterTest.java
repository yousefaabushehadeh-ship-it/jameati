package com.jameati.config;

import static org.assertj.core.api.Assertions.assertThat;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;
import org.springframework.mock.web.MockFilterChain;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.mock.web.MockHttpServletResponse;

class RateLimitFilterTest {
  private final RateLimitFilter filter = new RateLimitFilter(new ObjectMapper().findAndRegisterModules(), 2, 2);

  private int post(String path, String ip) throws Exception {
    var request = new MockHttpServletRequest("POST", path);
    request.setRemoteAddr(ip);
    var response = new MockHttpServletResponse();
    filter.doFilter(request, response, new MockFilterChain());
    return response.getStatus();
  }

  @Test
  void refreshAndLogoutDoNotUseUpTheLoginLimit() throws Exception {
    for (int i = 0; i < 10; i++) {
      assertThat(post("/api/v1/auth/refresh", "1.1.1.1")).isEqualTo(200);
      assertThat(post("/api/v1/auth/logout", "1.1.1.1")).isEqualTo(200);
    }
    assertThat(post("/api/v1/auth/login", "1.1.1.1")).isEqualTo(200);
  }

  @Test
  void loginIsLimitedPerVisitor() throws Exception {
    assertThat(post("/api/v1/auth/login", "1.1.1.1")).isEqualTo(200);
    assertThat(post("/api/v1/auth/login", "1.1.1.1")).isEqualTo(200);
    assertThat(post("/api/v1/auth/login", "1.1.1.1")).isEqualTo(429);
    assertThat(post("/api/v1/auth/login", "2.2.2.2")).isEqualTo(200);
  }
}
