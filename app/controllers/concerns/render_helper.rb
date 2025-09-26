module RenderHelper
  extend ActiveSupport::Concern

  def render_collection(records, serializer, pagy, view: nil)
    render json: {
      data: serializer.render_as_hash(records, view: view),
      meta: pagy_metadata(pagy)
    }, status: :ok
  end

  def render_resource(record, serializer, status: :ok, view: nil)
    render json: {
      data: serializer.render_as_hash(record, view: view)
    }, status: status
  end

  def render_errors(errors, status: :unprocessable_entity)
    render json: { errors: errors }, status: status
  end
end
