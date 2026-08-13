# frozen_string_literal: true

module WorkloadPaths
  class Path4790
    INDEX = 4790
    MODEL_OFFSETS = [12, 191, 11, 4, 189, 52, 147].freeze
    SALT = 17230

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
