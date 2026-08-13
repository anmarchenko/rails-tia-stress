# frozen_string_literal: true

module WorkloadPaths
  class Path5589
    INDEX = 5589
    MODEL_OFFSETS = [77, 159, 90, 140, 188, 14, 13, 169, 61, 167, 62, 10].freeze
    SALT = 21037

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
