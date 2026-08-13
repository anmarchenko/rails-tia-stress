# frozen_string_literal: true

module WorkloadPaths
  class Path2536
    INDEX = 2536
    MODEL_OFFSETS = [181, 135, 197, 198, 49, 106, 104, 107, 76].freeze
    SALT = 41264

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
