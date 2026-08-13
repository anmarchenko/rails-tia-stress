# frozen_string_literal: true

module WorkloadPaths
  class Path6842
    INDEX = 6842
    MODEL_OFFSETS = [83, 76, 101, 148, 170, 60, 85, 41, 94, 80].freeze
    SALT = 74298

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
