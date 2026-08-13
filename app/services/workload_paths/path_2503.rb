# frozen_string_literal: true

module WorkloadPaths
  class Path2503
    INDEX = 2503
    MODEL_OFFSETS = [157, 105, 88, 196, 102, 54].freeze
    SALT = 49563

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
