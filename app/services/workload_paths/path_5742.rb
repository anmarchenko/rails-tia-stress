# frozen_string_literal: true

module WorkloadPaths
  class Path5742
    INDEX = 5742
    MODEL_OFFSETS = [166, 158, 63, 82, 78, 160, 141].freeze
    SALT = 75494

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
