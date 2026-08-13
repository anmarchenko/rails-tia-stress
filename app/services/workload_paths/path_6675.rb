# frozen_string_literal: true

module WorkloadPaths
  class Path6675
    INDEX = 6675
    MODEL_OFFSETS = [187, 164, 108, 74, 143].freeze
    SALT = 99075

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
