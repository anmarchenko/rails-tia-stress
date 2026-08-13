# frozen_string_literal: true

module WorkloadPaths
  class Path1226
    INDEX = 1226
    MODEL_OFFSETS = [132, 48, 172, 43, 101, 25, 77].freeze
    SALT = 17625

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
