# frozen_string_literal: true

module WorkloadPaths
  class Path5934
    INDEX = 5934
    MODEL_OFFSETS = [85, 193, 133, 196, 152, 172, 138, 131, 148].freeze
    SALT = 68210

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
