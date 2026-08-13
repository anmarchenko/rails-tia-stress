# frozen_string_literal: true

module WorkloadPaths
  class Path3019
    INDEX = 3019
    MODEL_OFFSETS = [108, 113, 152, 101, 8, 109, 192, 46, 120, 18, 133].freeze
    SALT = 40785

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
