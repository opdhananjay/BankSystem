namespace AppTwo.Middelware
{
    public class ExceptionMiddleware 
    {
        private readonly RequestDelegate _next;
        private readonly ILogger _logger;
        public ExceptionMiddleware(RequestDelegate next,ILogger<ExceptionMiddleware> logger)
        {
            _next = next;
            _logger = logger;
        }
        public async Task InvokeAsync(HttpContext context)
        {
            try
            {
                await _next(context);
            }
            catch(Exception ex)
            {
                await HandleException(ex,context);
            }
        }
        private async Task HandleException(Exception e,HttpContext context)
        {
            context.Response.ContentType = "application/json";
            context.Response.StatusCode = 500;
            _logger.LogError(e.Message,e);
            await context.Response.WriteAsJsonAsync(
                new 
                {
                    Success = false,
                    Message = e.Message
                }
            );
        }

    }

    
}
