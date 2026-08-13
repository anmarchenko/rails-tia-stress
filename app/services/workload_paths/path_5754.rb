# frozen_string_literal: true

module WorkloadPaths
  class Path5754
    INDEX = 5754
    MODEL_OFFSETS = [67, 195, 64, 167, 146, 170, 151, 153, 135, 81, 136, 72].freeze
    SALT = 93566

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
