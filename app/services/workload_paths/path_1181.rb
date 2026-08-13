# frozen_string_literal: true

module WorkloadPaths
  class Path1181
    INDEX = 1181
    MODEL_OFFSETS = [172, 109, 180, 54, 112, 193, 91, 97].freeze
    SALT = 82310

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
