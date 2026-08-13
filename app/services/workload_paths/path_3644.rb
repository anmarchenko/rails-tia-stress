# frozen_string_literal: true

module WorkloadPaths
  class Path3644
    INDEX = 3644
    MODEL_OFFSETS = [198, 162, 43, 101, 88, 42, 16, 110, 39, 17].freeze
    SALT = 58042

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
