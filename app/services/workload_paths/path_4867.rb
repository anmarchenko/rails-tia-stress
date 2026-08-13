# frozen_string_literal: true

module WorkloadPaths
  class Path4867
    INDEX = 4867
    MODEL_OFFSETS = [168, 43, 17, 99, 191, 148, 113, 66, 45, 198, 95].freeze
    SALT = 68207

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
