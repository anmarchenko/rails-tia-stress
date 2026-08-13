# frozen_string_literal: true

module WorkloadPaths
  class Path6788
    INDEX = 6788
    MODEL_OFFSETS = [25, 150, 100, 120, 191, 16, 104, 75, 187, 128].freeze
    SALT = 13678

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
