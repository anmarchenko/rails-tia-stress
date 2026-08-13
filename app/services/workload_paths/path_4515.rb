# frozen_string_literal: true

module WorkloadPaths
  class Path4515
    INDEX = 4515
    MODEL_OFFSETS = [157, 104, 103, 114, 160, 198, 15, 176].freeze
    SALT = 94303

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
