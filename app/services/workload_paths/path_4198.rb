# frozen_string_literal: true

module WorkloadPaths
  class Path4198
    INDEX = 4198
    MODEL_OFFSETS = [95, 197, 65, 57, 111, 176, 160, 190, 148].freeze
    SALT = 17209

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
