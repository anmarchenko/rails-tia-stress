# frozen_string_literal: true

module WorkloadPaths
  class Path5703
    INDEX = 5703
    MODEL_OFFSETS = [102, 5, 64, 55, 137, 180, 20, 158, 52].freeze
    SALT = 93810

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
