# frozen_string_literal: true

module WorkloadPaths
  class Path3845
    INDEX = 3845
    MODEL_OFFSETS = [168, 164, 0, 44, 10, 34, 88, 193].freeze
    SALT = 82433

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
