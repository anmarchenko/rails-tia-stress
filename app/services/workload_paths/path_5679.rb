# frozen_string_literal: true

module WorkloadPaths
  class Path5679
    INDEX = 5679
    MODEL_OFFSETS = [191, 78, 184, 43, 108, 1].freeze
    SALT = 14305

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
