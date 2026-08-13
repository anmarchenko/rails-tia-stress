# frozen_string_literal: true

module WorkloadPaths
  class Path4679
    INDEX = 4679
    MODEL_OFFSETS = [109, 74, 50, 189, 98, 61, 159, 29, 44, 193, 97, 78].freeze
    SALT = 50535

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
