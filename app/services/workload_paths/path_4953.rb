# frozen_string_literal: true

module WorkloadPaths
  class Path4953
    INDEX = 4953
    MODEL_OFFSETS = [162, 44, 177, 104, 163, 152, 4, 18, 189, 43].freeze
    SALT = 71627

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
