# frozen_string_literal: true

module WorkloadPaths
  class Path2013
    INDEX = 2013
    MODEL_OFFSETS = [161, 126, 123, 116, 24, 168, 10, 12].freeze
    SALT = 82550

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
