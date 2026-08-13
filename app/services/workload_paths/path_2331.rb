# frozen_string_literal: true

module WorkloadPaths
  class Path2331
    INDEX = 2331
    MODEL_OFFSETS = [80, 20, 130, 149, 27, 184, 17].freeze
    SALT = 13206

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
