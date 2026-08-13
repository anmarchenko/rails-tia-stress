# frozen_string_literal: true

module WorkloadPaths
  class Path1815
    INDEX = 1815
    MODEL_OFFSETS = [171, 14, 60, 25, 123, 175, 156, 181, 43].freeze
    SALT = 49215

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
