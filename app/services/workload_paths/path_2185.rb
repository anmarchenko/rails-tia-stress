# frozen_string_literal: true

module WorkloadPaths
  class Path2185
    INDEX = 2185
    MODEL_OFFSETS = [138, 113, 48, 23, 27, 190, 143, 80, 184, 139, 67, 18].freeze
    SALT = 21684

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
