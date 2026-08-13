# frozen_string_literal: true

module WorkloadPaths
  class Path2222
    INDEX = 2222
    MODEL_OFFSETS = [54, 198, 59, 3, 21].freeze
    SALT = 41109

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
