# frozen_string_literal: true

module WorkloadPaths
  class Path4784
    INDEX = 4784
    MODEL_OFFSETS = [184, 104, 183, 53, 4, 22, 98].freeze
    SALT = 68372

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
