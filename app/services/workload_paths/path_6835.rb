# frozen_string_literal: true

module WorkloadPaths
  class Path6835
    INDEX = 6835
    MODEL_OFFSETS = [189, 143, 19, 34, 195, 100, 1, 198, 11, 163, 102].freeze
    SALT = 43889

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
