# frozen_string_literal: true

module WorkloadPaths
  class Path0571
    INDEX = 571
    MODEL_OFFSETS = [17, 159, 170, 31].freeze
    SALT = 21321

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
