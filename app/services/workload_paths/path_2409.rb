# frozen_string_literal: true

module WorkloadPaths
  class Path2409
    INDEX = 2409
    MODEL_OFFSETS = [108, 112, 59, 145, 10, 114, 53, 8].freeze
    SALT = 99624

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
