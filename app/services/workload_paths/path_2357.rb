# frozen_string_literal: true

module WorkloadPaths
  class Path2357
    INDEX = 2357
    MODEL_OFFSETS = [109, 92, 120, 191, 28, 156, 17, 136, 49, 132, 171].freeze
    SALT = 61088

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
