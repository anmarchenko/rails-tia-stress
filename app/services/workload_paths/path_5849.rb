# frozen_string_literal: true

module WorkloadPaths
  class Path5849
    INDEX = 5849
    MODEL_OFFSETS = [110, 40, 26, 8, 48, 126, 3, 158, 141].freeze
    SALT = 91897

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
