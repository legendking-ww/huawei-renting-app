import Http from "./http";

// 创建 Http 实例,作为全局Http请求对象
// 这样就可以在整个项目的任何地方使用 Http.get()、Http.post()、Http.delete()、Http.put()
export const http = new Http()