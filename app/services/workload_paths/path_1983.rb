# frozen_string_literal: true

module WorkloadPaths
  class Path1983
    INDEX = 1983
    MODEL_OFFSETS = [182, 173, 155, 71, 160, 157, 109, 189].freeze
    SALT = 79902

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
