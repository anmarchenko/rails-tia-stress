# frozen_string_literal: true

module WorkloadPaths
  class Path3742
    INDEX = 3742
    MODEL_OFFSETS = [152, 148, 65, 158, 141, 196, 194, 56, 161, 82, 132, 122].freeze
    SALT = 39964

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
