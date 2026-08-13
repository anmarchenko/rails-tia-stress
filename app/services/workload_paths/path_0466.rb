# frozen_string_literal: true

module WorkloadPaths
  class Path0466
    INDEX = 466
    MODEL_OFFSETS = [98, 64, 23, 177, 65, 172, 147, 186].freeze
    SALT = 52929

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
