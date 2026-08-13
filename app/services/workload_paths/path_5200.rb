# frozen_string_literal: true

module WorkloadPaths
  class Path5200
    INDEX = 5200
    MODEL_OFFSETS = [25, 141, 172, 199, 58, 164].freeze
    SALT = 55786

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
