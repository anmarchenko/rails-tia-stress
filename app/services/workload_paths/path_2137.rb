# frozen_string_literal: true

module WorkloadPaths
  class Path2137
    INDEX = 2137
    MODEL_OFFSETS = [43, 129, 191, 136, 157, 70, 61, 94, 64, 10].freeze
    SALT = 93495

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
