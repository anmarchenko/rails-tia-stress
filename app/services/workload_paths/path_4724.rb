# frozen_string_literal: true

module WorkloadPaths
  class Path4724
    INDEX = 4724
    MODEL_OFFSETS = [84, 123, 174, 17, 3, 132, 97].freeze
    SALT = 95708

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
