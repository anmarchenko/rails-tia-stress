# frozen_string_literal: true

module WorkloadPaths
  class Path4114
    INDEX = 4114
    MODEL_OFFSETS = [196, 176, 185, 34, 40, 191, 59, 198, 74, 113, 24].freeze
    SALT = 90789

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
