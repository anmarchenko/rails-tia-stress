# frozen_string_literal: true

module WorkloadPaths
  class Path6181
    INDEX = 6181
    MODEL_OFFSETS = [88, 20, 120, 180, 53, 143, 104, 75].freeze
    SALT = 29553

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
