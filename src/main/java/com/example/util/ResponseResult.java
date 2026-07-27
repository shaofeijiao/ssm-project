package com.example.util;

/**
 * 统一响应结果封装
 */
public class ResponseResult<T> {

    private int code;       // 状态码: 200-成功, 其他-失败
    private String msg;     // 提示信息
    private T data;         // 响应数据

    public static final int SUCCESS = 200;
    public static final int ERROR = 500;

    private ResponseResult() {}

    public static <T> ResponseResult<T> ok() {
        return ok(null);
    }

    public static <T> ResponseResult<T> ok(T data) {
        ResponseResult<T> result = new ResponseResult<>();
        result.code = SUCCESS;
        result.msg = "操作成功";
        result.data = data;
        return result;
    }

    public static <T> ResponseResult<T> ok(String msg, T data) {
        ResponseResult<T> result = new ResponseResult<>();
        result.code = SUCCESS;
        result.msg = msg;
        result.data = data;
        return result;
    }

    public static <T> ResponseResult<T> fail(String msg) {
        ResponseResult<T> result = new ResponseResult<>();
        result.code = ERROR;
        result.msg = msg;
        result.data = null;
        return result;
    }

    public static <T> ResponseResult<T> fail(int code, String msg) {
        ResponseResult<T> result = new ResponseResult<>();
        result.code = code;
        result.msg = msg;
        result.data = null;
        return result;
    }

    // ======== Getter / Setter ========
    public int getCode() { return code; }
    public void setCode(int code) { this.code = code; }
    public String getMsg() { return msg; }
    public void setMsg(String msg) { this.msg = msg; }
    public T getData() { return data; }
    public void setData(T data) { this.data = data; }
}
