# frozen_string_literal: true

module WorkloadPaths
  class Path6943
    INDEX = 6943
    MODEL_OFFSETS = [191, 142, 96, 73, 108, 59].freeze
    SALT = 64264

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
