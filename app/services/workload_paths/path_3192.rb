# frozen_string_literal: true

module WorkloadPaths
  class Path3192
    INDEX = 3192
    MODEL_OFFSETS = [156, 73, 191, 46, 199, 190, 110, 122].freeze
    SALT = 90077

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
