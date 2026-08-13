# frozen_string_literal: true

module WorkloadPaths
  class Path4917
    INDEX = 4917
    MODEL_OFFSETS = [116, 16, 157, 69, 176, 98, 164].freeze
    SALT = 13133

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
