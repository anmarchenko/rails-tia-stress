# frozen_string_literal: true

module WorkloadPaths
  class Path6513
    INDEX = 6513
    MODEL_OFFSETS = [191, 69, 82, 172, 1, 22, 65, 150, 130, 112].freeze
    SALT = 20896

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
