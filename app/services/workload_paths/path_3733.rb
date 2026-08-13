# frozen_string_literal: true

module WorkloadPaths
  class Path3733
    INDEX = 3733
    MODEL_OFFSETS = [101, 107, 132, 60, 15, 140, 143].freeze
    SALT = 41052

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
