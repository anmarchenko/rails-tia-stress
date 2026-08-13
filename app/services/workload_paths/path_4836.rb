# frozen_string_literal: true

module WorkloadPaths
  class Path4836
    INDEX = 4836
    MODEL_OFFSETS = [51, 13, 114, 84, 111, 35].freeze
    SALT = 65056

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
