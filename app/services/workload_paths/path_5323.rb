# frozen_string_literal: true

module WorkloadPaths
  class Path5323
    INDEX = 5323
    MODEL_OFFSETS = [37, 167, 166, 3, 177, 41, 114, 122, 118, 188, 62].freeze
    SALT = 82224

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
