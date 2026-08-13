# frozen_string_literal: true

module WorkloadPaths
  class Path4310
    INDEX = 4310
    MODEL_OFFSETS = [2, 174, 19, 190, 165, 15, 187, 178, 47, 17, 109, 183].freeze
    SALT = 25084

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
