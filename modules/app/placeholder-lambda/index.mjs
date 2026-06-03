export const handler = async (event) => {
  const path = event?.rawPath ?? '';

  if (path === '/v1/health') {
    return {
      statusCode: 200,
      headers: {
        'content-type': 'application/json'
      },
      body: JSON.stringify({
        status: 'ok',
        source: 'terraform-placeholder'
      })
    };
  }

  return {
    statusCode: 503,
    headers: {
      'content-type': 'application/json'
    },
    body: JSON.stringify({
      error: {
        code: 'SERVICE_NOT_READY',
        message: 'API code has not been deployed yet.'
      }
    })
  };
};

