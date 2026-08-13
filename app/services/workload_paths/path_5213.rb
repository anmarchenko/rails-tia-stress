# frozen_string_literal: true

module WorkloadPaths
  class Path5213
    INDEX = 5213
    MODEL_OFFSETS = [184, 12, 173, 107, 141, 119].freeze
    SALT = 73776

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
