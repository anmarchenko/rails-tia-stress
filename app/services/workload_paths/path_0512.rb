# frozen_string_literal: true

module WorkloadPaths
  class Path0512
    INDEX = 512
    MODEL_OFFSETS = [71, 4, 133, 169, 198, 15, 142, 111, 94].freeze
    SALT = 62505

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
