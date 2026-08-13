# frozen_string_literal: true

module WorkloadPaths
  class Path6860
    INDEX = 6860
    MODEL_OFFSETS = [191, 160, 75, 109, 1, 12, 15, 183, 199, 111, 8, 59].freeze
    SALT = 60217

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
